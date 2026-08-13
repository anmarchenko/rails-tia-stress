# frozen_string_literal: true

module WorkloadPaths
  class Path6157
    INDEX = 6157
    MODEL_OFFSETS = [158, 10, 15, 190, 60, 138, 71, 156, 61].freeze
    SALT = 97437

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
