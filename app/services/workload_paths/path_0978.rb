# frozen_string_literal: true

module WorkloadPaths
  class Path0978
    INDEX = 978
    MODEL_OFFSETS = [114, 87, 83, 159, 44, 14, 120, 135, 177, 17, 110, 190].freeze
    SALT = 72322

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
