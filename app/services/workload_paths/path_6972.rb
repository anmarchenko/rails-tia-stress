# frozen_string_literal: true

module WorkloadPaths
  class Path6972
    INDEX = 6972
    MODEL_OFFSETS = [175, 117, 39, 137, 54, 69, 60, 126, 66, 171, 88].freeze
    SALT = 44746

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
