# frozen_string_literal: true

module WorkloadPaths
  class Path6875
    INDEX = 6875
    MODEL_OFFSETS = [74, 56, 55, 125, 158, 137, 19, 87, 48].freeze
    SALT = 55345
    SHIFT = 9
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6875-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
