# frozen_string_literal: true

module WorkloadPaths
  class Path5786
    INDEX = 5786
    MODEL_OFFSETS = [185, 130, 44, 153, 87, 190].freeze
    SALT = 15219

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
