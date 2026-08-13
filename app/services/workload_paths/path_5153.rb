# frozen_string_literal: true

module WorkloadPaths
  class Path5153
    INDEX = 5153
    MODEL_OFFSETS = [161, 21, 30, 65, 125, 152, 58, 163, 167, 107, 26].freeze
    SALT = 77436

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
