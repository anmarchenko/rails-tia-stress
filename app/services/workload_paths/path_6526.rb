# frozen_string_literal: true

module WorkloadPaths
  class Path6526
    INDEX = 6526
    MODEL_OFFSETS = [129, 80, 125, 94, 180, 139, 197, 33, 140].freeze
    SALT = 33249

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
