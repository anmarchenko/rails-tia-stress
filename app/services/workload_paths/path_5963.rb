# frozen_string_literal: true

module WorkloadPaths
  class Path5963
    INDEX = 5963
    MODEL_OFFSETS = [162, 140, 57, 14, 79, 123, 28, 142, 194, 141, 31].freeze
    SALT = 75193
    SHIFT = 17
    WINDOW = 5
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5963-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
