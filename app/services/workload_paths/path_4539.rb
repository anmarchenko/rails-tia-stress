# frozen_string_literal: true

module WorkloadPaths
  class Path4539
    INDEX = 4539
    MODEL_OFFSETS = [102, 113, 84, 42, 138, 23, 65, 14, 175, 130, 116, 25].freeze
    SALT = 88056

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
