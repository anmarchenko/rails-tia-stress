# frozen_string_literal: true

module WorkloadPaths
  class Path5696
    INDEX = 5696
    MODEL_OFFSETS = [95, 90, 191, 34, 162, 48, 124, 87, 196, 164].freeze
    SALT = 20501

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
