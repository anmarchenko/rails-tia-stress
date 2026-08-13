# frozen_string_literal: true

module WorkloadPaths
  class Path4371
    INDEX = 4371
    MODEL_OFFSETS = [134, 69, 180, 92, 176, 153, 12, 74, 170].freeze
    SALT = 69155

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
