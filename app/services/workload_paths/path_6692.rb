# frozen_string_literal: true

module WorkloadPaths
  class Path6692
    INDEX = 6692
    MODEL_OFFSETS = [126, 167, 155, 181, 60, 94, 1, 15, 55, 176, 91, 111].freeze
    SALT = 30815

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
