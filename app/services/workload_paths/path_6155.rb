# frozen_string_literal: true

module WorkloadPaths
  class Path6155
    INDEX = 6155
    MODEL_OFFSETS = [42, 91, 194, 0, 123, 26, 154, 32, 92, 38, 100, 183].freeze
    SALT = 34849

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
