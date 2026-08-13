# frozen_string_literal: true

module WorkloadPaths
  class Path4753
    INDEX = 4753
    MODEL_OFFSETS = [51, 196, 172, 155, 102, 164, 152].freeze
    SALT = 94129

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
