# frozen_string_literal: true

module WorkloadPaths
  class Path2453
    INDEX = 2453
    MODEL_OFFSETS = [118, 146, 112, 11, 139, 55, 13, 196, 52].freeze
    SALT = 30624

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
