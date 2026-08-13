# frozen_string_literal: true

module WorkloadPaths
  class Path1852
    INDEX = 1852
    MODEL_OFFSETS = [173, 133, 122, 103, 107, 177, 151, 134, 195, 52, 51, 187].freeze
    SALT = 13890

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
