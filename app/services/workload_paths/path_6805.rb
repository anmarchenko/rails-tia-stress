# frozen_string_literal: true

module WorkloadPaths
  class Path6805
    INDEX = 6805
    MODEL_OFFSETS = [136, 45, 83, 167, 116, 196, 6, 92, 4, 157, 114, 188].freeze
    SALT = 67845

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
