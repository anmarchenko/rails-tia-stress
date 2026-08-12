# frozen_string_literal: true

module WorkloadPaths
  class Path5247
    INDEX = 5247
    MODEL_OFFSETS = [30, 86, 46, 26, 151, 134, 168, 169, 192, 84, 60].freeze
    SALT = 87610
    SHIFT = 17
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5247-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
