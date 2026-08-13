# frozen_string_literal: true

module WorkloadPaths
  class Path4120
    INDEX = 4120
    MODEL_OFFSETS = [119, 72, 178, 161, 151, 80, 10, 12, 45].freeze
    SALT = 37859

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
