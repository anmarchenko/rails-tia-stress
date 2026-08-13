# frozen_string_literal: true

module WorkloadPaths
  class Path2785
    INDEX = 2785
    MODEL_OFFSETS = [178, 109, 95, 76, 186, 166, 184, 39, 174, 130, 101].freeze
    SALT = 16893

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
