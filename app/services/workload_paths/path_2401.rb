# frozen_string_literal: true

module WorkloadPaths
  class Path2401
    INDEX = 2401
    MODEL_OFFSETS = [30, 108, 198, 22, 88, 8, 131, 69, 0, 10].freeze
    SALT = 31067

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
