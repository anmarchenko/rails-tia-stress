# frozen_string_literal: true

module WorkloadPaths
  class Path0864
    INDEX = 864
    MODEL_OFFSETS = [80, 157, 92, 115, 117, 79, 87, 61, 199, 63, 78, 123].freeze
    SALT = 42565
    SHIFT = 14
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0864-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
