# frozen_string_literal: true

module WorkloadPaths
  class Path6461
    INDEX = 6461
    MODEL_OFFSETS = [198, 58, 197, 181, 67, 100, 165, 60, 171].freeze
    SALT = 13064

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
