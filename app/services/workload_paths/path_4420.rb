# frozen_string_literal: true

module WorkloadPaths
  class Path4420
    INDEX = 4420
    MODEL_OFFSETS = [92, 45, 19, 162, 66, 142, 146, 74, 90, 22].freeze
    SALT = 23498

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
