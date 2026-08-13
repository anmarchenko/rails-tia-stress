# frozen_string_literal: true

module WorkloadPaths
  class Path6492
    INDEX = 6492
    MODEL_OFFSETS = [126, 165, 68, 39, 108, 142, 20, 181, 133, 157, 91, 134].freeze
    SALT = 41125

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
