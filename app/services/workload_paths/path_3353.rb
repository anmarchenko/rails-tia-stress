# frozen_string_literal: true

module WorkloadPaths
  class Path3353
    INDEX = 3353
    MODEL_OFFSETS = [111, 98, 51, 160, 199, 19, 7, 80, 152, 123, 87, 171].freeze
    SALT = 17071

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
