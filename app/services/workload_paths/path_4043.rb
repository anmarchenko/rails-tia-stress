# frozen_string_literal: true

module WorkloadPaths
  class Path4043
    INDEX = 4043
    MODEL_OFFSETS = [136, 73, 38, 160, 139, 88, 197, 3, 178, 42, 158].freeze
    SALT = 66131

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
