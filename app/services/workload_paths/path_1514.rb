# frozen_string_literal: true

module WorkloadPaths
  class Path1514
    INDEX = 1514
    MODEL_OFFSETS = [29, 75, 143, 113, 149, 188, 77, 109, 61, 195].freeze
    SALT = 54521
    SHIFT = 8
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1514-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
