# frozen_string_literal: true

module WorkloadPaths
  class Path1974
    INDEX = 1974
    MODEL_OFFSETS = [12, 173, 22, 179, 102, 122, 37, 67].freeze
    SALT = 30452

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
