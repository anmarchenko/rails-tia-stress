# frozen_string_literal: true

module WorkloadPaths
  class Path1190
    INDEX = 1190
    MODEL_OFFSETS = [158, 97, 96, 43, 155, 189, 111, 166, 60, 164, 198, 68].freeze
    SALT = 23224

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
