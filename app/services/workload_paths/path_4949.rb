# frozen_string_literal: true

module WorkloadPaths
  class Path4949
    INDEX = 4949
    MODEL_OFFSETS = [133, 157, 144, 34, 56, 134, 51, 148, 90, 92, 161, 22].freeze
    SALT = 87786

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
