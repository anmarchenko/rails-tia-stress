# frozen_string_literal: true

module WorkloadPaths
  class Path3853
    INDEX = 3853
    MODEL_OFFSETS = [52, 26, 106, 4, 152, 179, 97, 15, 35, 110, 168, 193].freeze
    SALT = 54678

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
