# frozen_string_literal: true

module WorkloadPaths
  class Path5897
    INDEX = 5897
    MODEL_OFFSETS = [120, 158, 96, 29, 13, 149, 174, 35, 114, 74, 143, 136].freeze
    SALT = 86000
    SHIFT = 22
    WINDOW = 2
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5897-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
