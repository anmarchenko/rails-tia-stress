# frozen_string_literal: true

module WorkloadPaths
  class Path3485
    INDEX = 3485
    MODEL_OFFSETS = [162, 174, 139, 190, 84, 87, 131, 52, 197, 51, 153, 58].freeze
    SALT = 75960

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
