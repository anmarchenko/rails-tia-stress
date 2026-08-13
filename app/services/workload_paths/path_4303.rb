# frozen_string_literal: true

module WorkloadPaths
  class Path4303
    INDEX = 4303
    MODEL_OFFSETS = [45, 146, 190, 102, 116, 46].freeze
    SALT = 39154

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
