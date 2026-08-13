# frozen_string_literal: true

module WorkloadPaths
  class Path5992
    INDEX = 5992
    MODEL_OFFSETS = [9, 68, 191, 41, 90, 22, 96, 24, 102, 111, 190].freeze
    SALT = 48328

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
