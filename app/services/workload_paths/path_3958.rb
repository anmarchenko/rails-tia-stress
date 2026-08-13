# frozen_string_literal: true

module WorkloadPaths
  class Path3958
    INDEX = 3958
    MODEL_OFFSETS = [144, 108, 116, 155, 167, 157, 22].freeze
    SALT = 65959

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
