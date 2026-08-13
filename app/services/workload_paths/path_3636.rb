# frozen_string_literal: true

module WorkloadPaths
  class Path3636
    INDEX = 3636
    MODEL_OFFSETS = [35, 97, 188, 199, 45, 14, 190].freeze
    SALT = 64310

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
