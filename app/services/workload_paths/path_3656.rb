# frozen_string_literal: true

module WorkloadPaths
  class Path3656
    INDEX = 3656
    MODEL_OFFSETS = [53, 38, 17, 55, 18, 184, 104].freeze
    SALT = 78514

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
