# frozen_string_literal: true

module WorkloadPaths
  class Path6286
    INDEX = 6286
    MODEL_OFFSETS = [151, 44, 109, 124, 184, 33, 34, 61, 162, 170, 85].freeze
    SALT = 78800
    SHIFT = 5
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6286-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
