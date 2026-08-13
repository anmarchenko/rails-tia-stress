# frozen_string_literal: true

module WorkloadPaths
  class Path4352
    INDEX = 4352
    MODEL_OFFSETS = [2, 151, 139, 38, 44, 187, 29, 134, 164, 48, 103].freeze
    SALT = 55683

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
