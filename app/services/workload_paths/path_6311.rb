# frozen_string_literal: true

module WorkloadPaths
  class Path6311
    INDEX = 6311
    MODEL_OFFSETS = [193, 57, 68, 36, 188, 117, 110].freeze
    SALT = 14312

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
