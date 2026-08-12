# frozen_string_literal: true

module WorkloadPaths
  class Path0296
    INDEX = 296
    MODEL_OFFSETS = [199, 8, 93, 149, 12, 123, 9, 156, 95, 166, 81, 60].freeze
    SALT = 44036
    SHIFT = 22
    WINDOW = 2
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0296-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
