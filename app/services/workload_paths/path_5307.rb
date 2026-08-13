# frozen_string_literal: true

module WorkloadPaths
  class Path5307
    INDEX = 5307
    MODEL_OFFSETS = [106, 192, 40, 84].freeze
    SALT = 67488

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
