# frozen_string_literal: true

module WorkloadPaths
  class Path4045
    INDEX = 4045
    MODEL_OFFSETS = [156, 65, 175, 87, 190, 44, 8, 42, 154, 59, 195].freeze
    SALT = 56605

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
