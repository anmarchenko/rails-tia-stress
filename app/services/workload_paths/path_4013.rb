# frozen_string_literal: true

module WorkloadPaths
  class Path4013
    INDEX = 4013
    MODEL_OFFSETS = [100, 50, 184, 67, 175, 19, 12, 52, 38, 114, 25, 64].freeze
    SALT = 36895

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
