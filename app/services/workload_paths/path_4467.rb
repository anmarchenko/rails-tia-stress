# frozen_string_literal: true

module WorkloadPaths
  class Path4467
    INDEX = 4467
    MODEL_OFFSETS = [191, 155, 186, 89, 81, 117, 140, 153, 66, 64].freeze
    SALT = 43844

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
