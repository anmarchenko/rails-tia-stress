# frozen_string_literal: true

module WorkloadPaths
  class Path2472
    INDEX = 2472
    MODEL_OFFSETS = [150, 122, 181, 172, 37, 105, 71].freeze
    SALT = 81361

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
