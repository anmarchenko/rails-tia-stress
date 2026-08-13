# frozen_string_literal: true

module WorkloadPaths
  class Path4940
    INDEX = 4940
    MODEL_OFFSETS = [164, 15, 8, 148, 187, 103, 78, 13, 73, 139, 108].freeze
    SALT = 71547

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
