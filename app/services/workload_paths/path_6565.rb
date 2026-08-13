# frozen_string_literal: true

module WorkloadPaths
  class Path6565
    INDEX = 6565
    MODEL_OFFSETS = [71, 98, 157, 101, 144, 2, 42, 43, 20, 195, 164, 41].freeze
    SALT = 56951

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
