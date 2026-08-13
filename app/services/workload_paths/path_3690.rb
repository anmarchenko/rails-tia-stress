# frozen_string_literal: true

module WorkloadPaths
  class Path3690
    INDEX = 3690
    MODEL_OFFSETS = [89, 72, 141, 111, 155, 122, 49, 58, 167, 20, 21].freeze
    SALT = 25472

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
