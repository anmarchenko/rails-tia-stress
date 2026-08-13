# frozen_string_literal: true

module WorkloadPaths
  class Path6742
    INDEX = 6742
    MODEL_OFFSETS = [167, 30, 16, 141, 143, 134, 33, 54, 82].freeze
    SALT = 55018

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
